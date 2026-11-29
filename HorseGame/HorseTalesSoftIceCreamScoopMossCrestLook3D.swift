import SceneKit
import UIKit

/// Soft HT SoftIceCreamScoopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceCreamScoopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWZBlooms(on: root)
        addDWZStems(on: root)
        addDWZLeaves(on: root)
        addDWZBees(on: root)
        addDWZDew(on: root)
        addDWZGrass(on: root)
        addDWZButterfly(on: root)
        addDWZStone(on: root)
        addDWZSoil(on: root)
        addDWZCloth(on: root)
        addDWZBase(on: root)
        addDWZShadow(on: root)
        polishSoftIceCreamScoopMossCrestMaterials(on: root)
    }

    private static func addDWZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceCreamScoopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWZStems(on root: SCNNode) {
        if root.childNode(withName: "htDWZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceCreamScoopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceCreamScoopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWZBees(on root: SCNNode) {
        if root.childNode(withName: "htDWZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceCreamScoopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWZDew(on root: SCNNode) {
        if root.childNode(withName: "htDWZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceCreamScoopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceCreamScoopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceCreamScoopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWZStone(on root: SCNNode) {
        if root.childNode(withName: "htDWZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceCreamScoopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceCreamScoopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceCreamScoopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWZBase(on root: SCNNode) {
        if root.childNode(withName: "htDWZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceCreamScoopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceCreamScoopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceCreamScoopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
