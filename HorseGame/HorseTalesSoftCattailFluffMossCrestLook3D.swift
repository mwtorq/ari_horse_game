import SceneKit
import UIKit

/// Soft HT SoftCattailFluffMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCattailFluffMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXckBlooms(on: root)
        addXckStems(on: root)
        addXckLeaves(on: root)
        addXckBees(on: root)
        addXckDew(on: root)
        addXckGrass(on: root)
        addXckButterfly(on: root)
        addXckStone(on: root)
        addXckSoil(on: root)
        addXckCloth(on: root)
        addXckBase(on: root)
        addXckShadow(on: root)
        polishSoftCattailFluffMossCrestMaterials(on: root)
    }

    private static func addXckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCattailFluffMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXckStems(on root: SCNNode) {
        if root.childNode(withName: "htXckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCattailFluffMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCattailFluffMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXckBees(on root: SCNNode) {
        if root.childNode(withName: "htXckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCattailFluffMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXckDew(on root: SCNNode) {
        if root.childNode(withName: "htXckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCattailFluffMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXckGrass(on root: SCNNode) {
        if root.childNode(withName: "htXckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCattailFluffMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCattailFluffMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXckStone(on root: SCNNode) {
        if root.childNode(withName: "htXckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCattailFluffMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXckSoil(on root: SCNNode) {
        if root.childNode(withName: "htXckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailFluffMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXckCloth(on root: SCNNode) {
        if root.childNode(withName: "htXckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailFluffMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXckBase(on root: SCNNode) {
        if root.childNode(withName: "htXckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailFluffMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXckShadow(on root: SCNNode) {
        if root.childNode(withName: "htXckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXckShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailFluffMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCattailFluffMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
