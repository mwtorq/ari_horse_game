import SceneKit
import UIKit

/// Soft HT SoftIchneumonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIchneumonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIhwBlooms(on: root)
        addIhwStems(on: root)
        addIhwLeaves(on: root)
        addIhwBees(on: root)
        addIhwDew(on: root)
        addIhwGrass(on: root)
        addIhwButterfly(on: root)
        addIhwStone(on: root)
        addIhwSoil(on: root)
        addIhwCloth(on: root)
        addIhwBase(on: root)
        addIhwShadow(on: root)
        polishSoftIchneumonMossCrestMaterials(on: root)
    }

    private static func addIhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIchneumonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIhwStems(on root: SCNNode) {
        if root.childNode(withName: "htIhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIchneumonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIchneumonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIhwBees(on root: SCNNode) {
        if root.childNode(withName: "htIhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIchneumonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIhwDew(on root: SCNNode) {
        if root.childNode(withName: "htIhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIchneumonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htIhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIchneumonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIchneumonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIhwStone(on root: SCNNode) {
        if root.childNode(withName: "htIhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIchneumonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htIhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIchneumonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htIhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIchneumonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIhwBase(on root: SCNNode) {
        if root.childNode(withName: "htIhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIchneumonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htIhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIchneumonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIchneumonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
