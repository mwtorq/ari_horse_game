import SceneKit
import UIKit

/// Soft HT SoftUndersealBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUndersealBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERCBlooms(on: root)
        addERCStems(on: root)
        addERCLeaves(on: root)
        addERCBees(on: root)
        addERCDew(on: root)
        addERCGrass(on: root)
        addERCButterfly(on: root)
        addERCStone(on: root)
        addERCSoil(on: root)
        addERCCloth(on: root)
        addERCBase(on: root)
        addERCShadow(on: root)
        polishSoftUndersealBrushMossCrestMaterials(on: root)
    }

    private static func addERCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softUndersealBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERCStems(on root: SCNNode) {
        if root.childNode(withName: "htERCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softUndersealBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softUndersealBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERCBees(on root: SCNNode) {
        if root.childNode(withName: "htERCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softUndersealBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERCDew(on root: SCNNode) {
        if root.childNode(withName: "htERCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softUndersealBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERCGrass(on root: SCNNode) {
        if root.childNode(withName: "htERCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softUndersealBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softUndersealBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERCStone(on root: SCNNode) {
        if root.childNode(withName: "htERCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softUndersealBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERCSoil(on root: SCNNode) {
        if root.childNode(withName: "htERCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUndersealBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERCCloth(on root: SCNNode) {
        if root.childNode(withName: "htERCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUndersealBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERCBase(on root: SCNNode) {
        if root.childNode(withName: "htERCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUndersealBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERCShadow(on root: SCNNode) {
        if root.childNode(withName: "htERCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUndersealBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUndersealBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
