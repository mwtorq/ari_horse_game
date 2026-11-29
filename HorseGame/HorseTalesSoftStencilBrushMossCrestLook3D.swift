import SceneKit
import UIKit

/// Soft HT SoftStencilBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStencilBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHRBlooms(on: root)
        addDHRStems(on: root)
        addDHRLeaves(on: root)
        addDHRBees(on: root)
        addDHRDew(on: root)
        addDHRGrass(on: root)
        addDHRButterfly(on: root)
        addDHRStone(on: root)
        addDHRSoil(on: root)
        addDHRCloth(on: root)
        addDHRBase(on: root)
        addDHRShadow(on: root)
        polishSoftStencilBrushMossCrestMaterials(on: root)
    }

    private static func addDHRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStencilBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHRStems(on root: SCNNode) {
        if root.childNode(withName: "htDHRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStencilBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStencilBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHRBees(on root: SCNNode) {
        if root.childNode(withName: "htDHRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStencilBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHRDew(on root: SCNNode) {
        if root.childNode(withName: "htDHRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStencilBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStencilBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStencilBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHRStone(on root: SCNNode) {
        if root.childNode(withName: "htDHRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStencilBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStencilBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStencilBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHRBase(on root: SCNNode) {
        if root.childNode(withName: "htDHRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStencilBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStencilBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStencilBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
