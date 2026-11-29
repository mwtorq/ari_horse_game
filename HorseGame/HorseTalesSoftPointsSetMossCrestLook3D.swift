import SceneKit
import UIKit

/// Soft HT SoftPointsSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPointsSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRGBlooms(on: root)
        addCRGStems(on: root)
        addCRGLeaves(on: root)
        addCRGBees(on: root)
        addCRGDew(on: root)
        addCRGGrass(on: root)
        addCRGButterfly(on: root)
        addCRGStone(on: root)
        addCRGSoil(on: root)
        addCRGCloth(on: root)
        addCRGBase(on: root)
        addCRGShadow(on: root)
        polishSoftPointsSetMossCrestMaterials(on: root)
    }

    private static func addCRGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPointsSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRGStems(on root: SCNNode) {
        if root.childNode(withName: "htCRGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPointsSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPointsSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRGBees(on root: SCNNode) {
        if root.childNode(withName: "htCRGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPointsSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRGDew(on root: SCNNode) {
        if root.childNode(withName: "htCRGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPointsSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPointsSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPointsSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRGStone(on root: SCNNode) {
        if root.childNode(withName: "htCRGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPointsSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPointsSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPointsSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRGBase(on root: SCNNode) {
        if root.childNode(withName: "htCRGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPointsSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPointsSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPointsSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
