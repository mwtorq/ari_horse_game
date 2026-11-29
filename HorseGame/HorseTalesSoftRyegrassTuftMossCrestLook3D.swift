import SceneKit
import UIKit

/// Soft HT SoftRyegrassTuftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRyegrassTuftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addObwBlooms(on: root)
        addObwStems(on: root)
        addObwLeaves(on: root)
        addObwBees(on: root)
        addObwDew(on: root)
        addObwGrass(on: root)
        addObwButterfly(on: root)
        addObwStone(on: root)
        addObwSoil(on: root)
        addObwCloth(on: root)
        addObwBase(on: root)
        addObwShadow(on: root)
        polishSoftRyegrassTuftMossCrestMaterials(on: root)
    }

    private static func addObwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htObwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRyegrassTuftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObwStems(on root: SCNNode) {
        if root.childNode(withName: "htObwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRyegrassTuftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addObwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htObwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRyegrassTuftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addObwBees(on root: SCNNode) {
        if root.childNode(withName: "htObwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRyegrassTuftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObwDew(on root: SCNNode) {
        if root.childNode(withName: "htObwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRyegrassTuftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addObwGrass(on root: SCNNode) {
        if root.childNode(withName: "htObwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRyegrassTuftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addObwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htObwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRyegrassTuftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObwStone(on root: SCNNode) {
        if root.childNode(withName: "htObwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRyegrassTuftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addObwSoil(on root: SCNNode) {
        if root.childNode(withName: "htObwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRyegrassTuftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObwCloth(on root: SCNNode) {
        if root.childNode(withName: "htObwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRyegrassTuftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObwBase(on root: SCNNode) {
        if root.childNode(withName: "htObwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRyegrassTuftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObwShadow(on root: SCNNode) {
        if root.childNode(withName: "htObwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRyegrassTuftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRyegrassTuftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
