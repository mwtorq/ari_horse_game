import SceneKit
import UIKit

/// Soft HT SoftBuckleSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKONBlooms(on: root)
        addKONStems(on: root)
        addKONLeaves(on: root)
        addKONBees(on: root)
        addKONDew(on: root)
        addKONGrass(on: root)
        addKONButterfly(on: root)
        addKONStone(on: root)
        addKONSoil(on: root)
        addKONCloth(on: root)
        addKONBase(on: root)
        addKONShadow(on: root)
        polishSoftBuckleSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKONStems(on root: SCNNode) {
        if root.childNode(withName: "htKONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKONBees(on root: SCNNode) {
        if root.childNode(withName: "htKONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKONDew(on root: SCNNode) {
        if root.childNode(withName: "htKONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKONGrass(on root: SCNNode) {
        if root.childNode(withName: "htKONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKONStone(on root: SCNNode) {
        if root.childNode(withName: "htKONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKONSoil(on root: SCNNode) {
        if root.childNode(withName: "htKONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKONCloth(on root: SCNNode) {
        if root.childNode(withName: "htKONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKONBase(on root: SCNNode) {
        if root.childNode(withName: "htKONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKONShadow(on root: SCNNode) {
        if root.childNode(withName: "htKONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKONShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
