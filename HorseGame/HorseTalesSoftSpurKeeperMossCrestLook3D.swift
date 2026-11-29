import SceneKit
import UIKit

/// Soft HT SoftSpurKeeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurKeeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICHBlooms(on: root)
        addICHStems(on: root)
        addICHLeaves(on: root)
        addICHBees(on: root)
        addICHDew(on: root)
        addICHGrass(on: root)
        addICHButterfly(on: root)
        addICHStone(on: root)
        addICHSoil(on: root)
        addICHCloth(on: root)
        addICHBase(on: root)
        addICHShadow(on: root)
        polishSoftSpurKeeperMossCrestMaterials(on: root)
    }

    private static func addICHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurKeeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICHStems(on root: SCNNode) {
        if root.childNode(withName: "htICHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurKeeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurKeeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICHBees(on root: SCNNode) {
        if root.childNode(withName: "htICHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurKeeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICHDew(on root: SCNNode) {
        if root.childNode(withName: "htICHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurKeeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICHGrass(on root: SCNNode) {
        if root.childNode(withName: "htICHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurKeeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurKeeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICHStone(on root: SCNNode) {
        if root.childNode(withName: "htICHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurKeeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICHSoil(on root: SCNNode) {
        if root.childNode(withName: "htICHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurKeeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICHCloth(on root: SCNNode) {
        if root.childNode(withName: "htICHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurKeeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICHBase(on root: SCNNode) {
        if root.childNode(withName: "htICHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurKeeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICHShadow(on root: SCNNode) {
        if root.childNode(withName: "htICHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurKeeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurKeeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
