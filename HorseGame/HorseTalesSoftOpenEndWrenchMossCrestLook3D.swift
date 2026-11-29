import SceneKit
import UIKit

/// Soft HT SoftOpenEndWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOpenEndWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVYBlooms(on: root)
        addCVYStems(on: root)
        addCVYLeaves(on: root)
        addCVYBees(on: root)
        addCVYDew(on: root)
        addCVYGrass(on: root)
        addCVYButterfly(on: root)
        addCVYStone(on: root)
        addCVYSoil(on: root)
        addCVYCloth(on: root)
        addCVYBase(on: root)
        addCVYShadow(on: root)
        polishSoftOpenEndWrenchMossCrestMaterials(on: root)
    }

    private static func addCVYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOpenEndWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVYStems(on root: SCNNode) {
        if root.childNode(withName: "htCVYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOpenEndWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOpenEndWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVYBees(on root: SCNNode) {
        if root.childNode(withName: "htCVYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOpenEndWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVYDew(on root: SCNNode) {
        if root.childNode(withName: "htCVYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOpenEndWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOpenEndWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOpenEndWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVYStone(on root: SCNNode) {
        if root.childNode(withName: "htCVYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOpenEndWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOpenEndWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOpenEndWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVYBase(on root: SCNNode) {
        if root.childNode(withName: "htCVYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOpenEndWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOpenEndWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOpenEndWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
