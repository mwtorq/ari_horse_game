import SceneKit
import UIKit

/// Soft HT SoftStillLakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStillLakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXasBlooms(on: root)
        addXasStems(on: root)
        addXasLeaves(on: root)
        addXasBees(on: root)
        addXasDew(on: root)
        addXasGrass(on: root)
        addXasButterfly(on: root)
        addXasStone(on: root)
        addXasSoil(on: root)
        addXasCloth(on: root)
        addXasBase(on: root)
        addXasShadow(on: root)
        polishSoftStillLakeMossCrestMaterials(on: root)
    }

    private static func addXasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStillLakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXasStems(on root: SCNNode) {
        if root.childNode(withName: "htXasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStillLakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStillLakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXasBees(on root: SCNNode) {
        if root.childNode(withName: "htXasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStillLakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXasDew(on root: SCNNode) {
        if root.childNode(withName: "htXasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStillLakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXasGrass(on root: SCNNode) {
        if root.childNode(withName: "htXasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStillLakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStillLakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXasStone(on root: SCNNode) {
        if root.childNode(withName: "htXasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStillLakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXasSoil(on root: SCNNode) {
        if root.childNode(withName: "htXasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStillLakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXasCloth(on root: SCNNode) {
        if root.childNode(withName: "htXasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStillLakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXasBase(on root: SCNNode) {
        if root.childNode(withName: "htXasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStillLakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXasShadow(on root: SCNNode) {
        if root.childNode(withName: "htXasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXasShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStillLakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStillLakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
