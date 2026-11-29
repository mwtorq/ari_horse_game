import SceneKit
import UIKit

/// Soft HT SoftAstragalusMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAstragalusMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAUBlooms(on: root)
        addAAUStems(on: root)
        addAAULeaves(on: root)
        addAAUBees(on: root)
        addAAUDew(on: root)
        addAAUGrass(on: root)
        addAAUButterfly(on: root)
        addAAUStone(on: root)
        addAAUSoil(on: root)
        addAAUCloth(on: root)
        addAAUBase(on: root)
        addAAUShadow(on: root)
        polishSoftAstragalusMossCrestMaterials(on: root)
    }

    private static func addAAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAstragalusMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAUStems(on root: SCNNode) {
        if root.childNode(withName: "htAAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAstragalusMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAstragalusMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAUBees(on root: SCNNode) {
        if root.childNode(withName: "htAAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAstragalusMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAUDew(on root: SCNNode) {
        if root.childNode(withName: "htAAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAstragalusMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAstragalusMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAstragalusMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAUStone(on root: SCNNode) {
        if root.childNode(withName: "htAAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAstragalusMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAstragalusMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAstragalusMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAUBase(on root: SCNNode) {
        if root.childNode(withName: "htAAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAstragalusMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAstragalusMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAstragalusMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
