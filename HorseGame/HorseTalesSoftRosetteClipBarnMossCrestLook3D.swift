import SceneKit
import UIKit

/// Soft HT SoftRosetteClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISHBlooms(on: root)
        addISHStems(on: root)
        addISHLeaves(on: root)
        addISHBees(on: root)
        addISHDew(on: root)
        addISHGrass(on: root)
        addISHButterfly(on: root)
        addISHStone(on: root)
        addISHSoil(on: root)
        addISHCloth(on: root)
        addISHBase(on: root)
        addISHShadow(on: root)
        polishSoftRosetteClipBarnMossCrestMaterials(on: root)
    }

    private static func addISHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISHStems(on root: SCNNode) {
        if root.childNode(withName: "htISHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISHBees(on root: SCNNode) {
        if root.childNode(withName: "htISHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISHDew(on root: SCNNode) {
        if root.childNode(withName: "htISHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISHGrass(on root: SCNNode) {
        if root.childNode(withName: "htISHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISHStone(on root: SCNNode) {
        if root.childNode(withName: "htISHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISHSoil(on root: SCNNode) {
        if root.childNode(withName: "htISHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISHCloth(on root: SCNNode) {
        if root.childNode(withName: "htISHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISHBase(on root: SCNNode) {
        if root.childNode(withName: "htISHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISHShadow(on root: SCNNode) {
        if root.childNode(withName: "htISHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
