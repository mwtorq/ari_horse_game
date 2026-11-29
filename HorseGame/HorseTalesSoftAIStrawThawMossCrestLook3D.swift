import SceneKit
import UIKit

/// Soft HT SoftAIStrawThawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAIStrawThawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFHBlooms(on: root)
        addGFHStems(on: root)
        addGFHLeaves(on: root)
        addGFHBees(on: root)
        addGFHDew(on: root)
        addGFHGrass(on: root)
        addGFHButterfly(on: root)
        addGFHStone(on: root)
        addGFHSoil(on: root)
        addGFHCloth(on: root)
        addGFHBase(on: root)
        addGFHShadow(on: root)
        polishSoftAIStrawThawMossCrestMaterials(on: root)
    }

    private static func addGFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAIStrawThawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFHStems(on root: SCNNode) {
        if root.childNode(withName: "htGFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAIStrawThawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAIStrawThawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFHBees(on root: SCNNode) {
        if root.childNode(withName: "htGFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAIStrawThawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFHDew(on root: SCNNode) {
        if root.childNode(withName: "htGFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAIStrawThawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAIStrawThawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAIStrawThawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFHStone(on root: SCNNode) {
        if root.childNode(withName: "htGFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAIStrawThawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAIStrawThawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAIStrawThawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFHBase(on root: SCNNode) {
        if root.childNode(withName: "htGFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAIStrawThawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAIStrawThawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAIStrawThawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
