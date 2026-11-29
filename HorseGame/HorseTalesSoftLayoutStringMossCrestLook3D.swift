import SceneKit
import UIKit

/// Soft HT SoftLayoutStringMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLayoutStringMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZZBlooms(on: root)
        addCZZStems(on: root)
        addCZZLeaves(on: root)
        addCZZBees(on: root)
        addCZZDew(on: root)
        addCZZGrass(on: root)
        addCZZButterfly(on: root)
        addCZZStone(on: root)
        addCZZSoil(on: root)
        addCZZCloth(on: root)
        addCZZBase(on: root)
        addCZZShadow(on: root)
        polishSoftLayoutStringMossCrestMaterials(on: root)
    }

    private static func addCZZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLayoutStringMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZZStems(on root: SCNNode) {
        if root.childNode(withName: "htCZZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLayoutStringMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLayoutStringMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZZBees(on root: SCNNode) {
        if root.childNode(withName: "htCZZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLayoutStringMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZZDew(on root: SCNNode) {
        if root.childNode(withName: "htCZZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLayoutStringMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLayoutStringMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLayoutStringMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZZStone(on root: SCNNode) {
        if root.childNode(withName: "htCZZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLayoutStringMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLayoutStringMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLayoutStringMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZZBase(on root: SCNNode) {
        if root.childNode(withName: "htCZZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLayoutStringMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLayoutStringMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLayoutStringMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
