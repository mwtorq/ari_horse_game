import SceneKit
import UIKit

/// Soft HT SoftHayNetBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayNetBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPHBlooms(on: root)
        addFPHStems(on: root)
        addFPHLeaves(on: root)
        addFPHBees(on: root)
        addFPHDew(on: root)
        addFPHGrass(on: root)
        addFPHButterfly(on: root)
        addFPHStone(on: root)
        addFPHSoil(on: root)
        addFPHCloth(on: root)
        addFPHBase(on: root)
        addFPHShadow(on: root)
        polishSoftHayNetBarnMossCrestMaterials(on: root)
    }

    private static func addFPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayNetBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPHStems(on root: SCNNode) {
        if root.childNode(withName: "htFPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayNetBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayNetBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPHBees(on root: SCNNode) {
        if root.childNode(withName: "htFPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayNetBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPHDew(on root: SCNNode) {
        if root.childNode(withName: "htFPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayNetBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayNetBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayNetBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPHStone(on root: SCNNode) {
        if root.childNode(withName: "htFPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayNetBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayNetBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayNetBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPHBase(on root: SCNNode) {
        if root.childNode(withName: "htFPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayNetBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayNetBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayNetBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
