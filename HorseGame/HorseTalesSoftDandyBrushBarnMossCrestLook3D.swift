import SceneKit
import UIKit

/// Soft HT SoftDandyBrushBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDandyBrushBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFLBlooms(on: root)
        addFFLStems(on: root)
        addFFLLeaves(on: root)
        addFFLBees(on: root)
        addFFLDew(on: root)
        addFFLGrass(on: root)
        addFFLButterfly(on: root)
        addFFLStone(on: root)
        addFFLSoil(on: root)
        addFFLCloth(on: root)
        addFFLBase(on: root)
        addFFLShadow(on: root)
        polishSoftDandyBrushBarnMossCrestMaterials(on: root)
    }

    private static func addFFLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDandyBrushBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFLStems(on root: SCNNode) {
        if root.childNode(withName: "htFFLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDandyBrushBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDandyBrushBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFLBees(on root: SCNNode) {
        if root.childNode(withName: "htFFLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDandyBrushBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFLDew(on root: SCNNode) {
        if root.childNode(withName: "htFFLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDandyBrushBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDandyBrushBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDandyBrushBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFLStone(on root: SCNNode) {
        if root.childNode(withName: "htFFLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDandyBrushBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandyBrushBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandyBrushBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFLBase(on root: SCNNode) {
        if root.childNode(withName: "htFFLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandyBrushBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandyBrushBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDandyBrushBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
