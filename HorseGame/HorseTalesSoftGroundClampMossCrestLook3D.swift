import SceneKit
import UIKit

/// Soft HT SoftGroundClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXGBlooms(on: root)
        addCXGStems(on: root)
        addCXGLeaves(on: root)
        addCXGBees(on: root)
        addCXGDew(on: root)
        addCXGGrass(on: root)
        addCXGButterfly(on: root)
        addCXGStone(on: root)
        addCXGSoil(on: root)
        addCXGCloth(on: root)
        addCXGBase(on: root)
        addCXGShadow(on: root)
        polishSoftGroundClampMossCrestMaterials(on: root)
    }

    private static func addCXGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXGStems(on root: SCNNode) {
        if root.childNode(withName: "htCXGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXGBees(on root: SCNNode) {
        if root.childNode(withName: "htCXGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXGDew(on root: SCNNode) {
        if root.childNode(withName: "htCXGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXGStone(on root: SCNNode) {
        if root.childNode(withName: "htCXGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroundClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroundClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXGBase(on root: SCNNode) {
        if root.childNode(withName: "htCXGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroundClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroundClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
