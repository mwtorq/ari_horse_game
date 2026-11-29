import SceneKit
import UIKit

/// Soft HT SoftBlanketClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSHBlooms(on: root)
        addFSHStems(on: root)
        addFSHLeaves(on: root)
        addFSHBees(on: root)
        addFSHDew(on: root)
        addFSHGrass(on: root)
        addFSHButterfly(on: root)
        addFSHStone(on: root)
        addFSHSoil(on: root)
        addFSHCloth(on: root)
        addFSHBase(on: root)
        addFSHShadow(on: root)
        polishSoftBlanketClipBarnMossCrestMaterials(on: root)
    }

    private static func addFSHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSHStems(on root: SCNNode) {
        if root.childNode(withName: "htFSHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSHBees(on root: SCNNode) {
        if root.childNode(withName: "htFSHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSHDew(on root: SCNNode) {
        if root.childNode(withName: "htFSHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSHStone(on root: SCNNode) {
        if root.childNode(withName: "htFSHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSHBase(on root: SCNNode) {
        if root.childNode(withName: "htFSHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
