import SceneKit
import UIKit

/// Soft HT SoftWreathBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEXBlooms(on: root)
        addJEXStems(on: root)
        addJEXLeaves(on: root)
        addJEXBees(on: root)
        addJEXDew(on: root)
        addJEXGrass(on: root)
        addJEXButterfly(on: root)
        addJEXStone(on: root)
        addJEXSoil(on: root)
        addJEXCloth(on: root)
        addJEXBase(on: root)
        addJEXShadow(on: root)
        polishSoftWreathBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJEXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEXStems(on root: SCNNode) {
        if root.childNode(withName: "htJEXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEXBees(on root: SCNNode) {
        if root.childNode(withName: "htJEXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEXDew(on root: SCNNode) {
        if root.childNode(withName: "htJEXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEXStone(on root: SCNNode) {
        if root.childNode(withName: "htJEXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEXBase(on root: SCNNode) {
        if root.childNode(withName: "htJEXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
