import SceneKit
import UIKit

/// Soft HT SoftBarnBootTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnBootTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPHBlooms(on: root)
        addGPHStems(on: root)
        addGPHLeaves(on: root)
        addGPHBees(on: root)
        addGPHDew(on: root)
        addGPHGrass(on: root)
        addGPHButterfly(on: root)
        addGPHStone(on: root)
        addGPHSoil(on: root)
        addGPHCloth(on: root)
        addGPHBase(on: root)
        addGPHShadow(on: root)
        polishSoftBarnBootTrayMossCrestMaterials(on: root)
    }

    private static func addGPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnBootTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPHStems(on root: SCNNode) {
        if root.childNode(withName: "htGPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnBootTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnBootTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPHBees(on root: SCNNode) {
        if root.childNode(withName: "htGPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnBootTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPHDew(on root: SCNNode) {
        if root.childNode(withName: "htGPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnBootTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnBootTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnBootTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPHStone(on root: SCNNode) {
        if root.childNode(withName: "htGPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnBootTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnBootTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnBootTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPHBase(on root: SCNNode) {
        if root.childNode(withName: "htGPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnBootTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnBootTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnBootTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
