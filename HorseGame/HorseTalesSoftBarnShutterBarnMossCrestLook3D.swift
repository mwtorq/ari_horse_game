import SceneKit
import UIKit

/// Soft HT SoftBarnShutterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnShutterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOHBlooms(on: root)
        addGOHStems(on: root)
        addGOHLeaves(on: root)
        addGOHBees(on: root)
        addGOHDew(on: root)
        addGOHGrass(on: root)
        addGOHButterfly(on: root)
        addGOHStone(on: root)
        addGOHSoil(on: root)
        addGOHCloth(on: root)
        addGOHBase(on: root)
        addGOHShadow(on: root)
        polishSoftBarnShutterBarnMossCrestMaterials(on: root)
    }

    private static func addGOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnShutterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOHStems(on root: SCNNode) {
        if root.childNode(withName: "htGOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnShutterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnShutterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOHBees(on root: SCNNode) {
        if root.childNode(withName: "htGOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnShutterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOHDew(on root: SCNNode) {
        if root.childNode(withName: "htGOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnShutterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnShutterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnShutterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOHStone(on root: SCNNode) {
        if root.childNode(withName: "htGOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnShutterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnShutterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnShutterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOHBase(on root: SCNNode) {
        if root.childNode(withName: "htGOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnShutterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnShutterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnShutterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
