import SceneKit
import UIKit

/// Soft HT SoftCamlockFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCamlockFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRYBlooms(on: root)
        addCRYStems(on: root)
        addCRYLeaves(on: root)
        addCRYBees(on: root)
        addCRYDew(on: root)
        addCRYGrass(on: root)
        addCRYButterfly(on: root)
        addCRYStone(on: root)
        addCRYSoil(on: root)
        addCRYCloth(on: root)
        addCRYBase(on: root)
        addCRYShadow(on: root)
        polishSoftCamlockFittingMossCrestMaterials(on: root)
    }

    private static func addCRYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCamlockFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRYStems(on root: SCNNode) {
        if root.childNode(withName: "htCRYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCamlockFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCamlockFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRYBees(on root: SCNNode) {
        if root.childNode(withName: "htCRYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCamlockFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRYDew(on root: SCNNode) {
        if root.childNode(withName: "htCRYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCamlockFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCamlockFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCamlockFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRYStone(on root: SCNNode) {
        if root.childNode(withName: "htCRYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCamlockFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCamlockFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCamlockFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRYBase(on root: SCNNode) {
        if root.childNode(withName: "htCRYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCamlockFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCamlockFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCamlockFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
