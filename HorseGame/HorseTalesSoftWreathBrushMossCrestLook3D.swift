import SceneKit
import UIKit

/// Soft HT SoftWreathBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFCBlooms(on: root)
        addJFCStems(on: root)
        addJFCLeaves(on: root)
        addJFCBees(on: root)
        addJFCDew(on: root)
        addJFCGrass(on: root)
        addJFCButterfly(on: root)
        addJFCStone(on: root)
        addJFCSoil(on: root)
        addJFCCloth(on: root)
        addJFCBase(on: root)
        addJFCShadow(on: root)
        polishSoftWreathBrushMossCrestMaterials(on: root)
    }

    private static func addJFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFCStems(on root: SCNNode) {
        if root.childNode(withName: "htJFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFCBees(on root: SCNNode) {
        if root.childNode(withName: "htJFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFCDew(on root: SCNNode) {
        if root.childNode(withName: "htJFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFCStone(on root: SCNNode) {
        if root.childNode(withName: "htJFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFCBase(on root: SCNNode) {
        if root.childNode(withName: "htJFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
