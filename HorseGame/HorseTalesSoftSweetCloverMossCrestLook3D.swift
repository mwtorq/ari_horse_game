import SceneKit
import UIKit

/// Soft HT SoftSweetCloverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweetCloverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAHBlooms(on: root)
        addAAHStems(on: root)
        addAAHLeaves(on: root)
        addAAHBees(on: root)
        addAAHDew(on: root)
        addAAHGrass(on: root)
        addAAHButterfly(on: root)
        addAAHStone(on: root)
        addAAHSoil(on: root)
        addAAHCloth(on: root)
        addAAHBase(on: root)
        addAAHShadow(on: root)
        polishSoftSweetCloverMossCrestMaterials(on: root)
    }

    private static func addAAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweetCloverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAHStems(on root: SCNNode) {
        if root.childNode(withName: "htAAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweetCloverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweetCloverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAHBees(on root: SCNNode) {
        if root.childNode(withName: "htAAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweetCloverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAHDew(on root: SCNNode) {
        if root.childNode(withName: "htAAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweetCloverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweetCloverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweetCloverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAHStone(on root: SCNNode) {
        if root.childNode(withName: "htAAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweetCloverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSweetCloverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSweetCloverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAHBase(on root: SCNNode) {
        if root.childNode(withName: "htAAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSweetCloverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSweetCloverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweetCloverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
