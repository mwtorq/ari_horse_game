import SceneKit
import UIKit

/// Soft HT SoftStallKitGrillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitGrillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJPBlooms(on: root)
        addHJPStems(on: root)
        addHJPLeaves(on: root)
        addHJPBees(on: root)
        addHJPDew(on: root)
        addHJPGrass(on: root)
        addHJPButterfly(on: root)
        addHJPStone(on: root)
        addHJPSoil(on: root)
        addHJPCloth(on: root)
        addHJPBase(on: root)
        addHJPShadow(on: root)
        polishSoftStallKitGrillMossCrestMaterials(on: root)
    }

    private static func addHJPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitGrillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJPStems(on root: SCNNode) {
        if root.childNode(withName: "htHJPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitGrillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitGrillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJPBees(on root: SCNNode) {
        if root.childNode(withName: "htHJPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitGrillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJPDew(on root: SCNNode) {
        if root.childNode(withName: "htHJPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitGrillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitGrillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitGrillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJPStone(on root: SCNNode) {
        if root.childNode(withName: "htHJPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitGrillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitGrillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitGrillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJPBase(on root: SCNNode) {
        if root.childNode(withName: "htHJPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitGrillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitGrillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitGrillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
