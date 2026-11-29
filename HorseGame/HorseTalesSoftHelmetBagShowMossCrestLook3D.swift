import SceneKit
import UIKit

/// Soft HT SoftHelmetBagShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetBagShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTJBlooms(on: root)
        addFTJStems(on: root)
        addFTJLeaves(on: root)
        addFTJBees(on: root)
        addFTJDew(on: root)
        addFTJGrass(on: root)
        addFTJButterfly(on: root)
        addFTJStone(on: root)
        addFTJSoil(on: root)
        addFTJCloth(on: root)
        addFTJBase(on: root)
        addFTJShadow(on: root)
        polishSoftHelmetBagShowMossCrestMaterials(on: root)
    }

    private static func addFTJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetBagShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTJStems(on root: SCNNode) {
        if root.childNode(withName: "htFTJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetBagShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetBagShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTJBees(on root: SCNNode) {
        if root.childNode(withName: "htFTJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetBagShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTJDew(on root: SCNNode) {
        if root.childNode(withName: "htFTJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetBagShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetBagShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetBagShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTJStone(on root: SCNNode) {
        if root.childNode(withName: "htFTJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetBagShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetBagShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetBagShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTJBase(on root: SCNNode) {
        if root.childNode(withName: "htFTJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetBagShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetBagShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetBagShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
