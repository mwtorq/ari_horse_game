import SceneKit
import UIKit

/// Soft HT SoftCattailReedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCattailReedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLakBlooms(on: root)
        addLakStems(on: root)
        addLakLeaves(on: root)
        addLakBees(on: root)
        addLakDew(on: root)
        addLakGrass(on: root)
        addLakButterfly(on: root)
        addLakStone(on: root)
        addLakSoil(on: root)
        addLakCloth(on: root)
        addLakBase(on: root)
        addLakShadow(on: root)
        polishSoftCattailReedMossCrestMaterials(on: root)
    }

    private static func addLakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCattailReedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLakStems(on root: SCNNode) {
        if root.childNode(withName: "htLakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCattailReedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCattailReedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLakBees(on root: SCNNode) {
        if root.childNode(withName: "htLakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCattailReedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLakDew(on root: SCNNode) {
        if root.childNode(withName: "htLakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCattailReedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLakGrass(on root: SCNNode) {
        if root.childNode(withName: "htLakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCattailReedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCattailReedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLakStone(on root: SCNNode) {
        if root.childNode(withName: "htLakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCattailReedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLakSoil(on root: SCNNode) {
        if root.childNode(withName: "htLakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailReedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLakCloth(on root: SCNNode) {
        if root.childNode(withName: "htLakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailReedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLakBase(on root: SCNNode) {
        if root.childNode(withName: "htLakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailReedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLakShadow(on root: SCNNode) {
        if root.childNode(withName: "htLakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLakShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailReedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCattailReedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
